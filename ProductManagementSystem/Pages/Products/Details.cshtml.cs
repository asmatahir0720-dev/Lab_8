using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using ProductManagementSystem.Data;
using ProductManagementSystem.Models;

namespace ProductManagementSystem.Pages.Products
{
    public class DetailsModel : PageModel
    {
        private readonly ProductRepository _repository;

        public DetailsModel(ProductRepository repository)
        {
            _repository = repository;
        }

        public Product? ProductDetails { get; set; }

        public async Task<IActionResult> OnGetAsync(int id)
        {
            ProductDetails = await _repository.GetByIdAsync(id);
            if (ProductDetails == null)
            {
                return NotFound();
            }
            return Page();
        }
    }
}
