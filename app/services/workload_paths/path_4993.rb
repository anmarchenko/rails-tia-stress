# frozen_string_literal: true

module WorkloadPaths
  class Path4993
    INDEX = 4993
    MODEL_OFFSETS = [20, 180, 192, 35, 9, 150, 102, 189].freeze
    SALT = 52905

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
