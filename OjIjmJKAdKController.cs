using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class OjIjmJKAdKController : ControllerBase
    {
        private readonly ILogger<OjIjmJKAdKController> _logger;

        public OjIjmJKAdKController(ILogger<OjIjmJKAdKController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            _logger.LogInformation("GET request received");
            return Ok(new { message = "Hello from OjIjmJKAdK Controller!", timestamp = DateTime.UtcNow });
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            _logger.LogInformation($"GET request for ID: {id}");
            return Ok(new { id = id, name = $"Item {id}", description = "Sample item from OjIjmJKAdK Controller" });
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received");
            return CreatedAtAction(nameof(GetById), new { id = 1 }, data);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            _logger.LogInformation($"PUT request for ID: {id}");
            return Ok(new { message = $"Item {id} updated successfully", data = data });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE request for ID: {id}");
            return Ok(new { message = $"Item {id} deleted successfully" });
        }
    }
}