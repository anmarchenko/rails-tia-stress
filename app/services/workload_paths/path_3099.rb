# frozen_string_literal: true

module WorkloadPaths
  class Path3099
    INDEX = 3099
    MODEL_OFFSETS = [193, 98, 14].freeze
    SALT = 24539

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
