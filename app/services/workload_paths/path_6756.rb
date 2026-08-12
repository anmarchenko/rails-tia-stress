# frozen_string_literal: true

module WorkloadPaths
  class Path6756
    INDEX = 6756
    MODEL_OFFSETS = [85, 106, 14, 44, 74, 148, 108, 155, 170, 127].freeze
    SALT = 95081
    SHIFT = 1
    WINDOW = 2
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6756-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
