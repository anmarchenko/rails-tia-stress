# frozen_string_literal: true

module WorkloadPaths
  class Path4471
    INDEX = 4471
    MODEL_OFFSETS = [65, 89, 123, 90, 186, 86, 132, 57, 70, 152, 45, 174].freeze
    SALT = 51918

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
