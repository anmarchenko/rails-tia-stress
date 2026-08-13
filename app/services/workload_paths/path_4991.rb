# frozen_string_literal: true

module WorkloadPaths
  class Path4991
    INDEX = 4991
    MODEL_OFFSETS = [190, 187, 154, 157, 19, 5, 179, 159, 130].freeze
    SALT = 16668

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
