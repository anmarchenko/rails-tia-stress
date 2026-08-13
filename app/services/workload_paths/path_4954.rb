# frozen_string_literal: true

module WorkloadPaths
  class Path4954
    INDEX = 4954
    MODEL_OFFSETS = [38, 99, 154, 174, 132, 153, 102, 141, 117, 16, 26].freeze
    SALT = 48036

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
