from django.contrib.auth.decorators import login_required
from django.shortcuts import render, redirect, get_object_or_404
from .models import Pet
from .forms import PetForm


@login_required
def my_pets_view(request):
    pets = Pet.objects.filter(owner=request.user)

    if request.method == "POST":
        form = PetForm(request.POST, request.FILES)
        if form.is_valid():
            pet = form.save(commit=False)
            pet.owner = request.user
            pet.save()
            return redirect("pets:my_pets")
    else:
        form = PetForm()

    return render(request, "pets/my_pets.html", {
        "pets": pets,
        "form": form,
    })


@login_required
def pet_edit_view(request, pk):
    pet = get_object_or_404(Pet, pk=pk, owner=request.user)

    if request.method == "POST":
        form = PetForm(request.POST, request.FILES, instance=pet)
        if form.is_valid():
            form.save()
            return redirect("pets:my_pets")
    else:
        form = PetForm(instance=pet)

    return render(request, "pets/pet_edit.html", {
        "pet": pet,
        "form": form,
    })

@login_required
def pet_delete_view(request, pk):
    pet = get_object_or_404(Pet, pk=pk, owner=request.user)

    if request.method == "POST":
        pet.delete()
        return redirect("pets:my_pets")

    # si alguien entra por GET, lo mandamos de vuelta
    return redirect("pets:my_pets")
