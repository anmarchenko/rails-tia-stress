# frozen_string_literal: true

module WorkloadPaths
  class Path3653
    INDEX = 3653
    MODEL_OFFSETS = [196, 52, 112, 180].freeze
    SALT = 25060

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
