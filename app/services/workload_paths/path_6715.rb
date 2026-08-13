# frozen_string_literal: true

module WorkloadPaths
  class Path6715
    INDEX = 6715
    MODEL_OFFSETS = [23, 125, 86, 131, 114, 132, 54, 57, 103, 145].freeze
    SALT = 24064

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
