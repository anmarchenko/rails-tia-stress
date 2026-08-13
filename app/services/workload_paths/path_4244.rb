# frozen_string_literal: true

module WorkloadPaths
  class Path4244
    INDEX = 4244
    MODEL_OFFSETS = [192, 36, 27, 59, 84, 60, 188, 79, 70, 43].freeze
    SALT = 87061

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
