MPICC=mpicc
CFLAGS=-std=c99
LDFLAGS=-lm
BINDIR=bin

OBJS=$(BINDIR)/printarr_par.o
BINS=$(addprefix $(BINDIR)/,stencil stencil_blocked stencil_mpi stencil_mpi_ddt stencil_mpi_ddt_overlap stencil_mpi_ddt_overlap_carttopo \
stencil_mpi_ddt_overlap_carttopo_neighcolls \
stencil_mpi_carttopo_neighcolls stencil_mpi_overlap_carttopo_neighcolls \
stencil_mpi_shmem stencil_mpi_ddt_rma ga_mpi_ddt_rma \
stencil_mpi_ddt_funneled stencil_mpi_ddt_multiple)

all: $(BINS)

$(BINDIR):
	mkdir -p $(BINDIR)

$(BINDIR)/%.o: %.c Makefile | $(BINDIR)
	$(MPICC) $(CFLAGS) $< -c -o $@

$(BINDIR)/stencil: stencil.c Makefile | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(LDFLAGS)

$(BINDIR)/stencil_blocked: stencil_blocked.c Makefile | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(LDFLAGS)

$(BINDIR)/stencil_mpi: stencil_mpi.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_carttopo_neighcolls: stencil_mpi_carttopo_neighcolls.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_overlap_carttopo_neighcolls: stencil_mpi_overlap_carttopo_neighcolls.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_overlap_carttopo_neighcolls: stencil_mpi_ddt_overlap_carttopo_neighcolls.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt: stencil_mpi_ddt.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_overlap: stencil_mpi_ddt_overlap.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_overlap_carttopo: stencil_mpi_ddt_overlap_carttopo.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_shmem: stencil_mpi_shmem.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_rma: stencil_mpi_ddt_rma.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/ga_mpi_ddt_rma: ga_mpi_ddt_rma.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_multiple: stencil_mpi_ddt_multiple.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -fopenmp -o $@ $< $(OBJS) $(LDFLAGS)

$(BINDIR)/stencil_mpi_ddt_funneled: stencil_mpi_ddt_funneled.c Makefile $(OBJS) | $(BINDIR)
	$(MPICC) $(CFLAGS) -fopenmp -o $@ $< $(OBJS) $(LDFLAGS)

clean:
	rm -rf $(BINDIR)
	rm -f output*.bmp
