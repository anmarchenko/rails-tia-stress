# frozen_string_literal: true

module WorkloadPaths
  class Path4279
    INDEX = 4279
    MODEL_OFFSETS = [191, 150, 62, 134, 22, 78].freeze
    SALT = 19491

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
