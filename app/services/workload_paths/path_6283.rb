# frozen_string_literal: true

module WorkloadPaths
  class Path6283
    INDEX = 6283
    MODEL_OFFSETS = [12, 117, 192, 82, 174, 118, 163, 102, 61, 183, 185, 116].freeze
    SALT = 55998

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
