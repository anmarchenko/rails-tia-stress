# frozen_string_literal: true

module WorkloadPaths
  class Path0666
    INDEX = 666
    MODEL_OFFSETS = [154, 28, 136, 187, 65, 39, 53, 162, 49].freeze
    SALT = 35626
    SHIFT = 19
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0666-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
