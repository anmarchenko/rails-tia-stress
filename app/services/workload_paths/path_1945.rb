# frozen_string_literal: true

module WorkloadPaths
  class Path1945
    INDEX = 1945
    MODEL_OFFSETS = [115, 125, 69, 9, 103, 144, 22, 53, 186, 71].freeze
    SALT = 41631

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
