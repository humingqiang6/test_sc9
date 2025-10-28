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
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble()
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Create([FromBody] CreateRandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var createdItem = new
            {
                Id = new Random().Next(1, 1000),
                Name = request.Name ?? "Unnamed Item",
                CreatedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(GetById), new { id = createdItem.Id }, createdItem);
        }
    }

    public class CreateRandomRequest
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }
}