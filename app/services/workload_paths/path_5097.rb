# frozen_string_literal: true

module WorkloadPaths
  class Path5097
    INDEX = 5097
    MODEL_OFFSETS = [149, 186, 120, 65, 96].freeze
    SALT = 27720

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
