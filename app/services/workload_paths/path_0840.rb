# frozen_string_literal: true

module WorkloadPaths
  class Path0840
    INDEX = 840
    MODEL_OFFSETS = [33, 21, 17, 107, 91, 31, 39, 150, 47, 155, 140].freeze
    SALT = 89319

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
