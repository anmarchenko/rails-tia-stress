# frozen_string_literal: true

module WorkloadPaths
  class Path4852
    INDEX = 4852
    MODEL_OFFSETS = [39, 32, 100, 177, 162, 95, 169, 51, 144, 57].freeze
    SALT = 39360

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
