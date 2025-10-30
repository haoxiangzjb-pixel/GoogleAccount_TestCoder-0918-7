using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherController : ControllerBase
    {
        private readonly ILogger<WeatherController> _logger;

        public WeatherController(ILogger<WeatherController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult GetWeather()
        {
            var random = new Random();
            var weatherData = new { 
                Id = random.Next(1, 100), 
                Location = "Random City",
                Temperature = random.Next(-10, 40),
                Conditions = GetRandomCondition(),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(weatherData);
        }

        [HttpGet("{id}")]
        public IActionResult GetWeather(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var random = new Random();
            var weatherData = new { 
                Id = id, 
                Location = $"Location {id}",
                Temperature = random.Next(-10, 40),
                Conditions = GetRandomCondition(),
                Humidity = random.Next(30, 90),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(weatherData);
        }

        [HttpPost]
        public IActionResult PostWeather([FromBody] WeatherInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var random = new Random();
            var result = new { 
                ProcessedId = random.Next(1, 1000),
                Location = input.Location ?? "Unknown",
                Forecast = "Sunny with a chance of rain",
                ProcessedAt = DateTime.UtcNow
            };
            return CreatedAtAction(nameof(GetWeather), new { id = result.ProcessedId }, result);
        }

        private string GetRandomCondition()
        {
            var conditions = new[] { "Sunny", "Cloudy", "Rainy", "Snowy", "Windy", "Foggy" };
            var random = new Random();
            return conditions[random.Next(conditions.Length)];
        }
    }

    public class WeatherInputModel
    {
        public string? Location { get; set; }
        public double Temperature { get; set; }
    }
}