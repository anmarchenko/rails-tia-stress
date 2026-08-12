# frozen_string_literal: true

module WorkloadPaths
  class Path2266
    INDEX = 2266
    MODEL_OFFSETS = [6, 55, 191, 65, 159, 26, 167, 91, 107, 35].freeze
    SALT = 95349
    SHIFT = 8
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2266-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
