# frozen_string_literal: true

module WorkloadPaths
  class Path1628
    INDEX = 1628
    MODEL_OFFSETS = [51, 1, 61, 163, 144, 15, 27, 125].freeze
    SALT = 11978

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
