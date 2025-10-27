using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var items = new[]
            {
                new { Id = 1, Name = "Item 1", Description = "First item" },
                new { Id = 2, Name = "Item 2", Description = "Second item" }
            };
            
            return Ok(items);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var item = new { Id = id, Name = $"Item {id}", Description = $"Item with ID {id}" };
            
            if (item == null)
            {
                return NotFound();
            }

            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic item)
        {
            if (item == null)
            {
                return BadRequest("Item cannot be null");
            }

            // In a real application, you would save the item to a database
            _logger.LogInformation("Item created: {ItemName}", item?.Name?.ToString());

            return CreatedAtAction(nameof(GetById), new { id = 1 }, item);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic item)
        {
            if (item == null || id <= 0)
            {
                return BadRequest("Invalid parameters");
            }

            // In a real application, you would update the item in a database
            _logger.LogInformation("Item updated: ID {Id}, ItemName {ItemName}", id, item?.Name?.ToString());

            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            // In a real application, you would delete the item from a database
            _logger.LogInformation("Item deleted: ID {Id}", id);

            return NoContent();
        }
    }
}