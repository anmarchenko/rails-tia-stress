# frozen_string_literal: true

module WorkloadPaths
  class Path6698
    INDEX = 6698
    MODEL_OFFSETS = [61, 51, 96, 156, 8, 35, 91, 106, 175, 162, 97].freeze
    SALT = 84871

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
