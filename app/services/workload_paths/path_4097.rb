# frozen_string_literal: true

module WorkloadPaths
  class Path4097
    INDEX = 4097
    MODEL_OFFSETS = [133, 38, 121, 96, 111, 8, 58, 123, 108, 122, 74].freeze
    SALT = 31000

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
