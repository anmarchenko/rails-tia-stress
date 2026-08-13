# frozen_string_literal: true

module WorkloadPaths
  class Path1634
    INDEX = 1634
    MODEL_OFFSETS = [45, 84, 124, 33, 41, 80, 21, 9, 161, 43, 182].freeze
    SALT = 82585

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
