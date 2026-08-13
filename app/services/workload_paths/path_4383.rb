# frozen_string_literal: true

module WorkloadPaths
  class Path4383
    INDEX = 4383
    MODEL_OFFSETS = [53, 7, 153, 40, 22, 123, 42, 182].freeze
    SALT = 14920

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
