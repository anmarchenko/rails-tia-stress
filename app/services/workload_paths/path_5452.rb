# frozen_string_literal: true

module WorkloadPaths
  class Path5452
    INDEX = 5452
    MODEL_OFFSETS = [100, 68, 51, 147, 55, 130, 132, 186, 152, 97, 143].freeze
    SALT = 92531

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
