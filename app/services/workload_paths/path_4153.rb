# frozen_string_literal: true

module WorkloadPaths
  class Path4153
    INDEX = 4153
    MODEL_OFFSETS = [51, 190, 35, 81, 156, 152, 189, 47, 73, 188, 16, 59].freeze
    SALT = 27724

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
