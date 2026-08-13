# frozen_string_literal: true

module WorkloadPaths
  class Path4405
    INDEX = 4405
    MODEL_OFFSETS = [107, 53, 60, 9, 105, 181, 188, 4].freeze
    SALT = 11561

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
