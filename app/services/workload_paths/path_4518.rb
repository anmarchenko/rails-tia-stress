# frozen_string_literal: true

module WorkloadPaths
  class Path4518
    INDEX = 4518
    MODEL_OFFSETS = [20, 179, 106, 73, 124, 117, 149, 15, 101].freeze
    SALT = 39631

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
