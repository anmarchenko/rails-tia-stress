# frozen_string_literal: true

module WorkloadPaths
  class Path0442
    INDEX = 442
    MODEL_OFFSETS = [153, 43, 125, 107, 139, 121, 41, 88, 193, 71, 5, 65].freeze
    SALT = 74178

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
