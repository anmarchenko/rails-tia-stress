# frozen_string_literal: true

module WorkloadPaths
  class Path4514
    INDEX = 4514
    MODEL_OFFSETS = [189, 186, 5, 37, 23, 13, 132, 153, 113, 28, 69].freeze
    SALT = 54316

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
