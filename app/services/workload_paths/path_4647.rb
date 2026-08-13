# frozen_string_literal: true

module WorkloadPaths
  class Path4647
    INDEX = 4647
    MODEL_OFFSETS = [69, 122, 145, 46, 11, 73, 133, 156].freeze
    SALT = 57234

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
