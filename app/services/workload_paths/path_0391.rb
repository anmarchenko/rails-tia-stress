# frozen_string_literal: true

module WorkloadPaths
  class Path0391
    INDEX = 391
    MODEL_OFFSETS = [45, 26, 82, 155, 177, 190, 51, 156].freeze
    SALT = 69130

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
