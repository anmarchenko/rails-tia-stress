# frozen_string_literal: true

module WorkloadPaths
  class Path4879
    INDEX = 4879
    MODEL_OFFSETS = [78, 105, 155, 112, 150, 89].freeze
    SALT = 45947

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
