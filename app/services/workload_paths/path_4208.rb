# frozen_string_literal: true

module WorkloadPaths
  class Path4208
    INDEX = 4208
    MODEL_OFFSETS = [157, 23, 198, 7, 69, 174, 1].freeze
    SALT = 45418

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
