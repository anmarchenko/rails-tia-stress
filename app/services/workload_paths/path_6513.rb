# frozen_string_literal: true

module WorkloadPaths
  class Path6513
    INDEX = 6513
    MODEL_OFFSETS = [191, 69, 82, 172, 1, 22, 65, 150, 130, 112].freeze
    SALT = 20896
    SHIFT = 2
    WINDOW = 4
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6513-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
