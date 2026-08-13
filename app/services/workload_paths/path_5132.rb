# frozen_string_literal: true

module WorkloadPaths
  class Path5132
    INDEX = 5132
    MODEL_OFFSETS = [168, 109, 82, 142, 52, 65, 63, 131, 24, 155, 186, 86].freeze
    SALT = 90901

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
