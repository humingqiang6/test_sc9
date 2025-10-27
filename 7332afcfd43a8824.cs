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
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomItemRequest request)
        {
            if (request == null)
                return BadRequest("Request body cannot be null");

            var response = new {
                Id = new Random().Next(1, 1000),
                Name = request.Name ?? "Unnamed Item",
                CreatedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = response.Id }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomItemRequest request)
        {
            if (request == null)
                return BadRequest("Request body cannot be null");

            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            var response = new {
                Id = id,
                Name = request.Name ?? "Unnamed Item",
                UpdatedAt = DateTime.UtcNow
            };

            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive integer");

            // In a real application, you would delete the item from your data store
            _logger.LogInformation($"Item with ID {id} was deleted");

            return NoContent();
        }
    }

    public class RandomItemRequest
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }
}