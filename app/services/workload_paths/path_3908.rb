# frozen_string_literal: true

module WorkloadPaths
  class Path3908
    INDEX = 3908
    MODEL_OFFSETS = [119, 7, 112, 41, 25, 107, 196, 34, 78, 108].freeze
    SALT = 93603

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
