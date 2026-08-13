# frozen_string_literal: true

module WorkloadPaths
  class Path4451
    INDEX = 4451
    MODEL_OFFSETS = [171, 50, 111, 142, 58, 84, 60, 38, 195].freeze
    SALT = 10695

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
