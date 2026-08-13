# frozen_string_literal: true

module WorkloadPaths
  class Path4965
    INDEX = 4965
    MODEL_OFFSETS = [53, 170, 83, 164, 42, 136, 28, 8, 181, 95, 80, 142].freeze
    SALT = 32847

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
