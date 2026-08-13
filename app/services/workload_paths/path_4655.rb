# frozen_string_literal: true

module WorkloadPaths
  class Path4655
    INDEX = 4655
    MODEL_OFFSETS = [161, 191, 70, 54, 188, 120, 11].freeze
    SALT = 76349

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
