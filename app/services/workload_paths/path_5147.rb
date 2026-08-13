# frozen_string_literal: true

module WorkloadPaths
  class Path5147
    INDEX = 5147
    MODEL_OFFSETS = [122, 23, 35, 146, 7, 162, 95, 181, 1, 26, 53].freeze
    SALT = 59524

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
