# frozen_string_literal: true

module WorkloadPaths
  class Path4596
    INDEX = 4596
    MODEL_OFFSETS = [181, 145, 53, 188, 121, 167, 155, 12, 85, 63, 91, 195].freeze
    SALT = 23675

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
