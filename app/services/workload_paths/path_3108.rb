# frozen_string_literal: true

module WorkloadPaths
  class Path3108
    INDEX = 3108
    MODEL_OFFSETS = [185, 11, 133, 193, 136, 49, 117, 100, 145, 139, 137, 107].freeze
    SALT = 41772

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
