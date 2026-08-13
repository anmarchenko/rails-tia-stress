# frozen_string_literal: true

module WorkloadPaths
  class Path4210
    INDEX = 4210
    MODEL_OFFSETS = [8, 150, 9, 159].freeze
    SALT = 68084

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
