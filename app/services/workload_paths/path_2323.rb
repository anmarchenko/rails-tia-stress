# frozen_string_literal: true

module WorkloadPaths
  class Path2323
    INDEX = 2323
    MODEL_OFFSETS = [98, 135, 57, 145, 88, 84, 28, 119, 61, 122].freeze
    SALT = 49492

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
