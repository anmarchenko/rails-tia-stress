# frozen_string_literal: true

module WorkloadPaths
  class Path4070
    INDEX = 4070
    MODEL_OFFSETS = [69, 1, 70, 100, 195, 22, 154, 194, 90, 155].freeze
    SALT = 26539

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
