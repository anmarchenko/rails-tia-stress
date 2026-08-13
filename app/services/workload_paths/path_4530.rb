# frozen_string_literal: true

module WorkloadPaths
  class Path4530
    INDEX = 4530
    MODEL_OFFSETS = [41, 62, 160, 129, 97, 8, 174, 123, 2, 58, 3, 15].freeze
    SALT = 58593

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
