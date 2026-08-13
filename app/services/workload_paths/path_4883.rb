# frozen_string_literal: true

module WorkloadPaths
  class Path4883
    INDEX = 4883
    MODEL_OFFSETS = [40, 165, 41, 12, 67, 96, 82, 6, 69, 138, 121].freeze
    SALT = 27356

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
