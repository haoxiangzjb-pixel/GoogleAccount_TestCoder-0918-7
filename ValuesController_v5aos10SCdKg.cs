using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ValuesController : ControllerBase
    {
        private static readonly string[] Values = 
        {
            "value1", "value2", "value3", "value4", "value5"
        };

        /// <summary>
        /// Gets all values.
        /// </summary>
        /// <returns>A list of values.</returns>
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(Values);
        }

        /// <summary>
        /// Gets a specific value by ID.
        /// </summary>
        /// <param name="id">The ID of the value.</param>
        /// <returns>The requested value.</returns>
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= Values.Length)
            {
                return NotFound();
            }
            
            return Ok(Values[id]);
        }

        /// <summary>
        /// Creates a new value.
        /// </summary>
        /// <param name="value">The value to add.</param>
        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            if (string.IsNullOrWhiteSpace(value))
            {
                return BadRequest("Value cannot be empty.");
            }

            var newArray = new string[Values.Length + 1];
            Array.Copy(Values, newArray, Values.Length);
            newArray[Values.Length] = value;
            Values = newArray;

            return CreatedAtAction(nameof(Get), new { id = Values.Length - 1 }, value);
        }

        /// <summary>
        /// Updates an existing value.
        /// </summary>
        /// <param name="id">The ID of the value to update.</param>
        /// <param name="value">The new value.</param>
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= Values.Length)
            {
                return NotFound();
            }

            if (string.IsNullOrWhiteSpace(value))
            {
                return BadRequest("Value cannot be empty.");
            }

            Values[id] = value;
            return NoContent();
        }

        /// <summary>
        /// Deletes a value.
        /// </summary>
        /// <param name="id">The ID of the value to delete.</param>
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= Values.Length)
            {
                return NotFound();
            }

            var newArray = new string[Values.Length - 1];
            Array.Copy(Values, 0, newArray, 0, id);
            Array.Copy(Values, id + 1, newArray, id, Values.Length - id - 1);
            Values = newArray;

            return NoContent();
        }
    }
}
