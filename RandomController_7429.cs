using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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
                new { Id = 1, Name = "Item 1", Description = "This is the first item" },
                new { Id = 2, Name = "Item 2", Description = "This is the second item" },
                new { Id = 3, Name = "Item 3", Description = "This is the third item" }
            };

            return Ok(items);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Item {id}", Description = $"This is item {id}" };
            
            if (item == null)
            {
                return NotFound();
            }

            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            // In a real application, you would validate and process the input
            _logger.LogInformation("POST endpoint called with: {@Value}", value);
            return Ok(new { message = "Item created successfully", data = value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            // In a real application, you would validate and update the specific item
            _logger.LogInformation("PUT endpoint called for ID {Id} with: {@Value}", id, value);
            return Ok(new { message = $"Item {id} updated successfully", data = value });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the specific item
            _logger.LogInformation("DELETE endpoint called for ID {Id}", id);
            return Ok(new { message = $"Item {id} deleted successfully" });
        }
    }
}