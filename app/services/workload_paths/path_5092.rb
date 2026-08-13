# frozen_string_literal: true

module WorkloadPaths
  class Path5092
    INDEX = 5092
    MODEL_OFFSETS = [20, 96, 180, 90, 76, 185, 126, 187, 91, 3, 92, 40].freeze
    SALT = 60713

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
