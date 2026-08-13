# frozen_string_literal: true

module WorkloadPaths
  class Path0234
    INDEX = 234
    MODEL_OFFSETS = [47, 33, 185, 152, 18, 190, 95, 120].freeze
    SALT = 16868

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
