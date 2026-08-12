# frozen_string_literal: true

module WorkloadPaths
  class Path6785
    INDEX = 6785
    MODEL_OFFSETS = [196, 83, 59, 95, 195, 134, 70, 184, 161, 139, 41].freeze
    SALT = 21408
    SHIFT = 11
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6785-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
