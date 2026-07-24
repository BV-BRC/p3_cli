=head1 Submit a Whole-Genome SNP Analysis Job

This script submits a request for MultiLocus Sequence Typing job to BV-BRC.  It accepts as input a genome group, and selects core and
accessory functions based on the selected species. It then analyzes the genomes for how they differ from each other regarding those 
functions.

=head1 Usage Synopsis

    p3-submit-predict-structure [options] output-path output-name

Start a protein structure prediction job.  The output path is the name of a directory in the workspace to which the results will be written, 
and the output name is the name of the job. This service provides a uniform method for accessing protein-folding prediction services. The
default is to automatically select the best service for the job, but you can also specify a particular service to use.  The output path and name are required.

There must be at least one input file. Input files can be protein FASTA, DNA FASTA, or RNA FASTA. In addition, you can specify a ligand to be used in the fold,
either via a three-letter code or a SMILES string.  If you specify a ligand, the service will attempt to fold each protein with the ligand bound.  
If you do not specify a ligand, the service will attempt to fold each protein without any ligands. Finally, you can specify a multiple sequence alignment (MSA) file.
If you specify an MSA, the service will attempt to fold the proteins using the MSA as a guide.  An MSA is required for OpenFold, Boltz, and Chai. For ESMfold,
this parameter is ignored. AlphaFold will build its own MSA.

Numerous tuning parameters are available, but not all of them are supported by all services. Unused tuning parameters will be ignored.

=head2 Command-Line Options

=head3 Common Options

=over 4

=item --workspace-path-prefix

Prefix to be put in front of the output path.  This is optional, and is provided for uniformity with other commands.

=item --workspace-upload-path

Name of workspace directory to which local files should be uploaded.

=item --overwrite

If a file to be uploaded already exists and this parameter is specified, it will be overwritten; otherwise, the script will error out.

=item --help

Display the command-line usage and exit.

=item --dry-run

Display the JSON submission string and exit without invoking the service or uploading files.

=back

=head3 Protein Input Options

=over 4

=item --input-file

A protein FASTA file to be used as input.  This option can be specified multiple times to provide multiple input files.

=item --dna-file

A DNA FASTA file to be used as input.  This option can be specified multiple times to provide multiple input files.

=item --rna-file

A RNA FASTA file to be used as input.  This option can be specified multiple times to provide multiple input files.

=back

=head3 Sequence Options

=over 4

=item --ligand

A three-letter code for a ligand to be used in the fold. May be specified multiple times to provide multiple ligands. The default is no ligand.

=item --smiles

A SMILES string for a ligand to be used in the fold. May be specified multiple times to provide multiple ligands  The default is no ligand.

=item --msa-file

A pre-computed multiple sequence alignment file to be used as a guide in the fold. This is required for OpenFold, Boltz, and Chai. 
For ESMfold, this parameter is ignored. AlphaFold will build its own MSA.

=item --constraint-path

Name of a JSON file containing constraints to be used in the fold. This option is only used by Chai.

=item --template-hits-path

Name of a pre-computed template hits file to be used in the fold. This option is only used by Chai.

=back

=head3 Tuning Options

=over 4

=item --tool

The protein-folding tool to be used.  The default is to automatically select the best tool for the job (C<auto>). The other
options are C<boltz>, C<openfold>, C<chai>, C<alphafold>, and C<esmfold>.  Not all tools support all options, and unused options will be ignored.

=item --num-samples

The number of diffusion samples to use. The default is C<1>. This option is used by Boltz, OpenFold, and Chai.

=item --num-recycles

The number of recycling iterations to use. The default is C<2>. This option is used by Chai, ESMfold, and AlphaFold.

=item --seed

The random number seed to use. The default is C<42>. This option is used by AlphaFold, and Chai.

=item --device

Computing device to use-- C<cpu> or C<gpu>. The default is C<gpu>. This option is only used by ESMfold.

=item --sampling-steps

Number of diffusion sampling steps to use. The default is C<200>. This option is only used by Boltz and Chai.

=item --use-potentials

If specified, the service will use potentials for improved physical plausibility. The default is to not use potentials. This option is
only used by Boltz.

=item --no-esm-embeddings

If specified, Chai will not use ESM2 language model embeddings. The default is to use ESM2 embeddings. This option is only relevant for Chai.

=item --use-templates-server

If specified, Chai will use an external PDB server to obtain template structures. The default is to not use the server. This option is only relevant for Chai.

=item --num-trunk-samples

The number of trunk samples to use per prediction. The default is C<1>. This option is only used by Chai.

=item --recycle-msa-subsample

The number of sequences to subsample from the MSA for recycling. The default is C<0>, which means ALL. This option is only used by Chai.

=item --no-low-memory

Disable low-memory mode. The default is to use low-memory mode. This option is only used by Chai.

=item --af2-model-preset

The AlphaFold model preset to use. The default is C<monomer>. The other options are C<multimer>, C<monomer_ptm>, and C<monomer_casp14>.
This option is only used by AlphaFold.

=item --af2-db-preset

The AlphaFold database preset to use. The default is C<reduced_dbs>. The other option is C<full_dbs>. This option is only used by AlphaFold.

=item --af2-max-template-data

The maximum template date to use for AlphaFold. The default is C<2022-01-01>. This option is only used by AlphaFold.

=item --fp16

If specified, ESMFold will use half-precision floating point numbers for computation. The default is to use full precision. This option is only used by ESMfold.

=item --chunk-size

The chunk size to use for long sequences in ESMFold. The default is C<1024>. This option is only used by ESMfold.

=item --max-tokens-per-batch

The maximum number of tokens per batch to use for multi-sequence input in ESMFold. The default is C<4096>. This option is only used by ESMfold.

=item --num-diffusion-samples

The number of diffusion samples per query. The default is C<5>. This option is only used by OpenFold.

=item --num-model-seeds

The number of independent model seeds to use for each query. The default is C<1>. This option is only used by OpenFold.

=item --use-templates

If specified, PDB template structures will be used in the fold. The default is to not use templates. This option is only used by OpenFold.

=back

=head3 Output Options

=over 4

=item --output-format

The primary output format to be used-- C<pdb> or C<mmcif>. The default is C<pdb>. Both formats are produced; this option merely decides which one should be
primary.

=item --report-name

The prefix to use for all the report file names. The default is C<report>.

=item --report-format

Which characterization reports to emit. The default is C<all>, which means all reports will be produced. The other options are 
C<html>, C<pdf>, C<json>, and C<both>, which means both HTML and PDF reports will be produced.

=back

=cut

use strict;
use Getopt::Long;
use Bio::KBase::AppService::Client;
use P3AuthToken;
use Data::Dumper;
use Bio::KBase::AppService::CommonSpec;
use Bio::KBase::AppService::UploadSpec;

## These are used to validate the select-type options.

use constant TOOLS => {
    auto => 1,
    boltz => 1,
    openfold => 1,
    chai => 1,
    alphafold => 1,
    esmfold => 1,
};

use constant DEVICES => {
    cpu => 1,
    gpu => 1,
};

use constant AF2_MODEL_PRESETS => {
    monomer => 1,
    multimer => 1,
    monomer_ptm => 1,
    monomer_casp14 => 1,
};

use constant AF2_DB_PRESETS => {
    reduced_dbs => 1,
    full_dbs => 1,
};

use constant OUTPUT_FORMATS => {
    pdb => 1,
    mmcif => 1,
};

use constant REPORT_FORMATS => {
    all => 1,
    html => 1,
    pdf => 1,
    json => 1,
    both => 1,
};

# Insure we're logged in.
my $p3token = P3AuthToken->new();
if (! $p3token->token()) {
    die "You must be logged into BV-BRC to use this script.";
}
# Get a common-specification processor and an uploader.
my $commoner = Bio::KBase::AppService::CommonSpec->new();
my $uploader = Bio::KBase::AppService::UploadSpec->new($p3token);

# Get the application service helper.
my $app_service = Bio::KBase::AppService::Client->new();

# Declare the option variables and their defaults.
my $inputFile;
my $dnaFile;
my $rnaFile;
my $ligand = [];
my $smiles = [];
my $msaFile;
my $constraintPath;
my $templateHitsPath;
my $tool = 'auto';
my $numSamples = 1;
my $numRecycles = 2;
my $seed = 42;
my $device = 'gpu';
my $samplingSteps = 200;
my $usePotentials;
my $noEsmEmbeddings;
my $useTemplatesServer;
my $numTrunkSamples = 1;
my $recycleMsaSubsample = 0;
my $noLowMemory;
my $af2ModelPreset = 'monomer';
my $af2DbPreset = 'reduced_dbs';
my $af2MaxTemplateData = '2022-01-01';
my $fp16;
my $chunkSize = 1024;
my $maxTokensPerBatch = 4096;
my $numDiffusionSamples = 5;
my $numModelSeeds = 1;
my $useTemplates;
my $outputFormat = 'pdb';
my $reportName = 'report';
my $reportFormat = 'all';

# Now we parse the options.
GetOptions($commoner->options(),
        "--input-file=s" => \$inputFile,
        "--dna-file=s" => \$dnaFile,
        "--rna-file=s" => \$rnaFile,
        "--ligand=s@" => \$ligand,
        "--smiles=s@" => \$smiles,
        "--msa-file=s" => \$msaFile,
        "--constraint-path=s" => \$constraintPath,
        "--template-hits-path=s" => \$templateHitsPath,
        "--tool=s" => \$tool,
        "--num-samples=i" => \$numSamples,
        "--num-recycles=i" => \$numRecycles,
        "--seed=i" => \$seed,
        "--device=s" => \$device,
        "--sampling-steps=i" => \$samplingSteps,
        "--use-potentials" => \$usePotentials,
        "--no-esm-embeddings" => \$noEsmEmbeddings,
        "--use-templates-server" => \$useTemplatesServer,
        "--num-trunk-samples=i" => \$numTrunkSamples,
        "--recycle-msa-subsample=i" => \$recycleMsaSubsample,
        "--no-low-memory" => \$noLowMemory,
        "--af2-model-preset=s" => \$af2ModelPreset,
        "--af2-db-preset=s" => \$af2DbPreset,
        "--af2-max-template-data=s" => \$af2MaxTemplateData,
        "--fp16" => \$fp16,
        "--chunk-size=i" => \$chunkSize,
        "--max-tokens-per-batch=i" => \$maxTokensPerBatch,
        "--num-diffusion-samples=i" => \$numDiffusionSamples,
        "--num-model-seeds=i" => \$numModelSeeds,
        "--use-templates" => \$useTemplates,
        "--output-format=s" => \$outputFormat,
        "--report-name=s" => \$reportName,
        "--report-format=s" => \$reportFormat,
        );
# Verify the argument count.
if (! $ARGV[0] || ! $ARGV[1]) {
    die "Too few parameters-- output path and output name are required.";
} elsif (scalar @ARGV > 2) {
    die "Too many parameters-- only output path and output name should be specified.  Found : \"" . join('", "', @ARGV) . '"';
}

# Insure we have input.
if (! $inputFile && ! $dnaFile && ! $rnaFile) {
    die "At least one input file must be specified: --input-file, --dna-file, or --rna-file.";
}

# Validate select-type options.
if (!TOOLS->{$tool}) {
    die "Invalid tool specified: $tool";
}
if (!DEVICES->{$device}) {
    die "Invalid device specified: $device";
}
if (!AF2_MODEL_PRESETS->{$af2ModelPreset}) {
    die "Invalid AF2 model preset specified: $af2ModelPreset";
}
if (!AF2_DB_PRESETS->{$af2DbPreset}) {
    die "Invalid AF2 DB preset specified: $af2DbPreset";
}
if (!OUTPUT_FORMATS->{$outputFormat}) {
    die "Invalid output format specified: $outputFormat";
}
if (!REPORT_FORMATS->{$reportFormat}) {
    die "Invalid report format specified: $reportFormat";
}

# Handle the output path and name.
my ($outputPath, $outputFile) = $uploader->output_spec(@ARGV);
# Set up the other files.
if ($inputFile) {
    $inputFile = $uploader->fix_file_name($inputFile, 'feature_protein_fasta');
}
if ($dnaFile) {
    $dnaFile = $uploader->fix_file_name($dnaFile, 'feature_dna_fasta');
}
if ($rnaFile) {
    $rnaFile = $uploader->fix_file_name($rnaFile, 'feature_dna_fasta');
}
if ($msaFile) {
    $msaFile = $uploader->fix_file_name($msaFile, 'aligned_protein_fasta');
}
if ($constraintPath) {
    $constraintPath = $uploader->fix_file_name($constraintPath, 'json');
}
if ($templateHitsPath) {
    $templateHitsPath = $uploader->fix_file_name($templateHitsPath, 'txt');
}

# Build the parameter structure.
my $params = {
    input_file => $inputFile,
    dna_file => $dnaFile,
    rna_file => $rnaFile,
    ligand => $ligand,
    smiles => $smiles,
    msa_file => $msaFile,
    constraint_path => $constraintPath,
    template_hits_path => $templateHitsPath,
    tool => $tool,
    num_samples => $numSamples,
    num_recycles => $numRecycles,
    seed => $seed,
    device => $device,
    sampling_steps => $samplingSteps,
    use_potentials => $usePotentials,
    no_esm_embeddings => $noEsmEmbeddings,
    use_templates_server => $useTemplatesServer,
    num_trunk_samples => $numTrunkSamples,
    recycle_msa_subsample => $recycleMsaSubsample,
    no_low_memory => $noLowMemory,
    af2_model_preset => $af2ModelPreset,
    af2_db_preset => $af2DbPreset,
    af2_max_template_data => $af2MaxTemplateData,
    fp16 => $fp16,
    chunk_size => $chunkSize,
    max_tokens_per_batch => $maxTokensPerBatch,
    num_diffusion_samples => $numDiffusionSamples,
    num_model_seeds => $numModelSeeds,
    use_templates => $useTemplates,
    output_format => $outputFormat,
    report_name => $reportName,
    report_format => $reportFormat,
    output_path => $outputPath,
    output_file => $outputFile,
};
# Submit the job.
$commoner->submit($app_service, $uploader, $params, PredictStructure => 'Predict Protein Structure');
